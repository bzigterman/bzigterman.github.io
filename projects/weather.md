---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 12:54 PM CT, December 15</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-15_1855.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-15_1855_mobile.png" alt="" />
</picture>

Today's high is 30°, which is 8° *colder* than yesterday. Tomorrow is expected to be 1° **warmer** than today.

Currently:

- 30°
- Overcast
- 81% humidity
- 6 mph wind
- 100% cloud cover
- 36 AQI 🟩
- About 2.8 inches of snow on the ground
- 1.82 inches of snow in the past 24 hours
- 0.19 inches of snow and 0.04 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Tue:  0.00"     19 ------ 30
Wed:  0.00"   16 --------- 32
Thu:  0.06"       24 ------ 34
Fri:  0.00"      21 ------- 34
<b>Sat:  0.00"       23 ------ 35</b>
<b>Sun:  0.00"           30 ------- 44</b>
Mon:  0.00"              36 ------- 49
Tue:  0.00"                   45 ------- 58
Wed:  0.80"                       53 --- 58
Thu:  0.01"       23 ----------------- 55
Fri:  0.00"      21 --- 26
<b>Sat:  0.00"     20 --------- 36</b>
<b>Sun:  0.00"          29 -------- 43</b>
Mon:  0.00"           31 --------- 48
Tue:  0.01"           30 ------- 44
Wed:  0.00"      21 ----- 31</code></pre>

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


