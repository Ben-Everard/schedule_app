package app.stubn.local_house

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Mom's Today home-screen widget. Dumb on purpose: the Flutter app computes the
 * exact lines from the DayView and stores them via home_widget; this just draws
 * them. Tapping anywhere opens the full Today screen. Empty lines are hidden.
 */
class TodayWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (widgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.today_widget)

            views.setTextViewText(
                R.id.widget_day,
                widgetData.getString("day", "Today") ?: "Today"
            )
            setOrHide(views, R.id.widget_date, widgetData.getString("date", ""))
            setOrHide(views, R.id.widget_part, widgetData.getString("part", ""))
            setOrHide(views, R.id.widget_focus_label, widgetData.getString("focusLabel", ""))
            setOrHide(views, R.id.widget_focus, widgetData.getString("focus", ""))
            setOrHide(views, R.id.widget_upnext, widgetData.getString("upNext", ""))

            // Tap anywhere → open the app (full Today screen).
            val pendingIntent = HomeWidgetLaunchIntent.getActivity(
                context,
                MainActivity::class.java
            )
            views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)

            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }

    /** Show text, or hide the row entirely when it's blank ("empty means hidden"). */
    private fun setOrHide(views: RemoteViews, viewId: Int, text: String?) {
        if (text.isNullOrBlank()) {
            views.setViewVisibility(viewId, View.GONE)
        } else {
            views.setViewVisibility(viewId, View.VISIBLE)
            views.setTextViewText(viewId, text)
        }
    }
}
