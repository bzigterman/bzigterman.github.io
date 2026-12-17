---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 01:13 AM CT, December 17</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-17_0713.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-17_0713_mobile.png" alt="" />
</picture>

Today's high is 35°, which is 4° **warmer** than yesterday. Tomorrow is expected to be 4° *colder* than today.

Currently:

- 31°
- Mostly Cloudy
- 84% humidity
- 5 mph wind
- 68% cloud cover
- 61 AQI 🟨
- About 2.4 inches of snow on the ground
- 0.33 inches of snow and 0.15 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.12"        30 --- 35
Fri:  0.03"     26 --- 31
<b>Sat:  0.00"   23 ---------- 39</b>
<b>Sun:  0.00"         32 ---------- 48</b>
Mon:  0.00"             38 ---------- 55
Tue:  0.06"                  47 ---- 53
Wed:  0.71"              40 ------------ 59
Thu:  0.02"     26 --------- 40
Fri:  0.02"   23 ----- 31
<b>Sat:  0.00"      27 ---------- 44</b>
<b>Sun:  0.00"      27 ----- 36</b>
Mon:  0.00"    25 --------- 39
Tue:  0.00"        31 ------------ 50
Wed:  0.00"                  46 ----- 54
Thu:  0.01"             39 ---------- 54</code></pre>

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


