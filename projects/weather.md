---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 11:10 AM CT, December 30</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-30_1710.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-30_1710_mobile.png" alt="" />
</picture>

Today's high is 33°, which is 4° *colder* than yesterday. Tomorrow is expected to be 5° **warmer** than today.

Currently:

- 28°
- Mostly Clear
- 91% humidity
- 4 mph wind
- 30% cloud cover
- 57 AQI 🟨

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Wed:  0.00"   20 -------- 33
Thu:  0.00"    22 ---------- 38
Fri:  0.01"          32 --------- 48
<b>Sat:  0.00"               40 --- 46</b>
<b>Sun:  0.01"              38 ---- 45</b>
Mon:  0.51"                42 -- 46
Tue:  0.02"                  45 ---- 52
Wed:  0.00"                 43 ---- 50
Thu:  0.06"               40 ----- 49
Fri:  0.00"                  46 ------ 56
<b>Sat:  0.11"                     50 -- 54</b>
<b>Sun:  0.02"                     50 ----- 59</b>
Mon:  0.69"                     51 ---- 57
Tue:  0.86"                  46 ------ 55
Wed:  0.08"               41 ---- 47
Thu:  0.00"             37 ---- 44</code></pre>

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




