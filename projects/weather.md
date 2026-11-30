---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 03:22 PM CT, November 30</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-11-30_2122.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-11-30_2122_mobile.png" alt="" />
</picture>

Today's high is 40°, which is 4° *colder* than yesterday. Tomorrow is expected to be 0° **warmer** than today.

Currently:

- 40°
- Partly Cloudy
- 71% humidity
- 3 mph wind
- 51% cloud cover
- 40 AQI 🟩
- 0.15 inches of rain in the past 24 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Mon:  0.00"    31 ------- 40
Tue:  0.00"    32 ------- 40
Wed:  0.00"       35 ---------------- 56
Thu:  0.00"                 48 -------- 59
Fri:  0.55"                  50 ------ 57
<b>Sat:  0.00"                   51 ------ 58</b>
<b>Sun:  1.41"                47 --- 51</b>
Mon:  0.00"       36 --------- 47
Tue:  0.00"     33 ----------- 47
Wed:  0.00"          39 ------ 47
Thu:  0.00"        37 ------ 45
Fri:  0.00"     33 -------------- 51
<b>Sat:  0.00"              45 ---------- 57</b>
<b>Sun:  0.39"          39 ------------ 54</b>
Mon:  0.03"      34 ----- 41
Tue:  0.74"      34 -- 37</code></pre>

The current weather is posted regularly on Mastodon <a rel="me" href="https://mastodon.social/@ChampaignWeather">@ChampaignWeather@mastodon.social</a>

## [Compare Forecast Models »]({{ site.baseurl }}/projects/weather/forecasts)



## Temperature History

<iframe src="/interactive/champaign_weather_year.html" width="100%" height="500"> 
</iframe>

The chart above is my attempt at recreating the classic [*New York Times* weather chart](https://www.nytimes.com/interactive/2016/02/18/upshot/the-times-classic-weather-chart-now-online-with-3000-cities.html), which was [highlighted by Ed Tufte](https://www.edwardtufte.com/bboard/q-and-a-fetch-msg?msg_id=00014g) in his book *The Visual Display of Quantitative Information*.

## [Seasonal Forecast »]({{ site.baseurl }}/projects/weather/seasonal)

<picture>
  <source srcset="{{ site.baseurl }}/plots/temp_history.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/temp_history_mobile.png" alt="" />
</picture>

## [Soil »]({{ site.baseurl }}/projects/weather/soil)

## Severe Thunderstorm Outlook

![](https://www.spc.noaa.gov/products/activity_loop.gif)

<p class="updated_time">Source: <a href="https://www.spc.noaa.gov">NOAA/NWS Storm Prediction Center</a>.</p> 




