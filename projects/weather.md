---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 04:42 AM CT, December 24</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-24_1042.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-24_1042_mobile.png" alt="" />
</picture>

Today's high is 29°, which is 29° *colder* than yesterday. Tomorrow is expected to be 9° **warmer** than today.

Currently:

- 25°
- Flurries
- 75% humidity
- 19 mph wind
- 100% cloud cover
- 27 AQI 🟩
- 0.63 inches of rain in the past 24 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.00"     24 ---- 29
Fri:  0.00"   21 ----------- 38
<b>Sat:  0.02"            34 ------ 44</b>
<b>Sun:  0.00"         30 -------- 42</b>
Mon:  0.00"           32 ------ 42
Tue:  0.00"         29 ------ 39
Wed:  0.00"       27 ------- 38
Thu:  0.00"       27 --------- 40
Fri:  0.00"         30 --------- 44
<b>Sat:  0.00"                41 ------ 49</b>
<b>Sun:  0.12"                    46 ------ 55</b>
Mon:  0.55"                41 ---------- 55
Tue:  0.00"             36 ------- 46
Wed:  0.00"              37 ---- 44
Thu:  0.00"            34 ----- 42</code></pre>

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




