package com.mydomain.homescreen_widgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin

class NewsWidget : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (widgetId in appWidgetIds) {

            val widgetData = HomeWidgetPlugin.getData(context)
            val views = RemoteViews(context.packageName, R.layout.news_widget)

            views.setTextViewText(
                R.id.headline_title,
                widgetData.getString("headline_title", "No title")
            )

            views.setTextViewText(
                R.id.headline_description,
                widgetData.getString("headline_description", "No description")
            )

            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
