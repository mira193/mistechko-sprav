package com.mistechko.sprav

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class MistechkoWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.widget_layout).apply {
                val tasksText = widgetData.getString("tasks_text", "Відкрийте Містечко Справ ✨")
                val sparksText = widgetData.getString("sparks_text", "15 ✨")
                setTextViewText(R.id.widget_tasks, tasksText)
                setTextViewText(R.id.widget_sparks, sparksText)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
