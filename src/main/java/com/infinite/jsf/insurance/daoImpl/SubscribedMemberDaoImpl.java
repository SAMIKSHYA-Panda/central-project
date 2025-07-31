package com.infinite.jsf.insurance.daoImpl;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.hibernate.Hibernate;
import org.hibernate.Query;
import org.hibernate.Session;
import org.hibernate.Transaction;

import com.infinite.jsf.insurance.dao.SubscribedMemberDao;
import com.infinite.jsf.insurance.model.SubscribedMember;
import com.infinite.jsf.insurance.model.Subscription;
import com.infinite.jsf.util.SessionHelper;
/**
 * Implementation of the SubscribedMemberDao interface.
 * Handles database operations related to SubscribedMember entities.
 */
public class SubscribedMemberDaoImpl implements SubscribedMemberDao {
	 /**
     * Searches for subscribed members by either:
     * - Subscription ID, or
     * - Recipient H-ID and Date of Birth (DOB).
     *
     * If both criteria are provided, results matching either will be returned.
     *
     * subscriptionId The subscription ID to search by (optional).
     * hId The recipient's health ID to search by (optional).
     * dob The recipient's date of birth to search by (optional).
     * @return A list of matching SubscribedMember objects.
     */
	public List<SubscribedMember> searchBySubscriptionIdOrHidAndDob(String subscriptionId, String hId, Date dob) {
		 Session session = SessionHelper.getSessionFactory().openSession();
		    Transaction tx = null;
		    List<SubscribedMember> results = new ArrayList<>();

		    try {
		        tx = session.beginTransaction();

		        String hql = "FROM SubscribedMember sm WHERE ";
		        boolean hasSubscriptionId = subscriptionId != null && !subscriptionId.trim().isEmpty();
		        boolean hasHidAndDob = hId != null && !hId.trim().isEmpty() && dob != null;

		        if (hasSubscriptionId && hasHidAndDob) {
		            hql += "\"(sm.subscription.subscriptionId = :subscriptionId) OR (sm.hId = :hId AND sm.dob = :dob)";
		        } else if (hasSubscriptionId) {
		            hql += "sm.subscription.subscriptionId = :subscriptionId";
		        } else if (hasHidAndDob) {
		            hql += "sm.hId = :hId AND sm.dob = :dob";
		        } else {
		            return results;
		        }

		        Query query = session.createQuery(hql);

		        if (hasSubscriptionId) {
		            query.setParameter("subscriptionId", subscriptionId);
		        }
		        if (hasHidAndDob) {
		            query.setParameter("hId", hId);
		            query.setParameter("dob", dob);
		        }

		        results = query.list();
		        tx.commit();

		        System.out.println(" Found results: " + results.size());
		    } catch (Exception e) {
		        if (tx != null) tx.rollback();
		        e.printStackTrace();
		    } finally {
		        session.close();
		    }

		    return results;
		}
	}