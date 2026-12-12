---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 05:04 PM CT, December 12</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-12_2304.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-12_2304_mobile.png" alt="" />
</picture>

Today's high is 58°, which is 12° **warmer** than yesterday. Tomorrow is expected to be 12° *colder* than today.

Currently:

- 53°
- Drizzle and Breezy
- 61% humidity
- 18 mph wind
- 67% cloud cover
- 30 AQI 🟩
- 3.51 inches of snow and 0.19 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;"><b>Sat:  0.02"               38 ----------- 58</b>
<b>Sun:  0.00"          30 --------- 46</b>
Mon:  0.65"         27 ---- 34
Tue:  0.00"    19 ------ 30
Wed:  0.00"   17 ----------- 36
Thu:  0.15"          29 --- 35
Fri:  0.00"        25 ----- 34
<b>Sat:  0.00"        26 ------- 38</b>
<b>Sun:  0.00"              36 ----- 46</b>
Mon:  0.02"            33 ------ 43
Tue:  0.00"         27 ------- 40
Wed:  0.00"           31 -------- 45
Thu:  0.04"          29 ---- 37
Fri:  0.00"         27 ------ 38
<b>Sat:  0.00"         27 ------ 38</b>
<b>Sun:  0.15"          29 -- 33</b></code></pre>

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


