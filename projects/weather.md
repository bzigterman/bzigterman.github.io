---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 06:55 PM CT, December 16</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-17_0055.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-17_0055_mobile.png" alt="" />
</picture>

Today's high is 30°, which is 0° *colder* than yesterday. Tomorrow is expected to be 5° **warmer** than today.

Currently:

- 26°
- Partly Cloudy
- 91% humidity
- 8 mph wind
- 42% cloud cover
- 62 AQI 🟨
- About 2.4 inches of snow on the ground
- 0.06 inches of rain and 0.03 inches of snow expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Wed:  0.00"   13 ---------- 30
Thu:  0.06"            29 --- 34
Fri:  0.00"         24 ----- 32
<b>Sat:  0.00"         23 -------- 38</b>
<b>Sun:  0.00"             31 -------- 46</b>
Mon:  0.00"                 38 --------- 54
Tue:  0.05"                     45 --- 51
Wed:  0.74"                  40 ------- 53
Thu:  0.11"        21 ----------- 41
Fri:  0.02"        22 ----- 31
<b>Sat:  0.01"           28 ------- 39</b>
<b>Sun:  0.00"       20 ------ 31</b>
Mon:  0.00"      19 ----- 28
Tue:  0.00"      18 ----- 28
Wed:  0.00"       20 -------- 35
Thu:  0.00"           28 ------- 40</code></pre>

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


## Winter Storm Severity Index

![](https://www.wpc.ncep.noaa.gov/wwd/wssi/images/WSSI_Overall_CONUS.png)

<p class="updated_time">Source: <a href="https://www.wpc.ncep.noaa.gov/wwd/wssi/wssi.php">NOAA/NWS Weather Prediction Center</a>.</p> 


