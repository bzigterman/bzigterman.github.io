---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 02:20 AM CT, December 28</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-28_0820.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-28_0820_mobile.png" alt="" />
</picture>

Today's high is 43°, which is 3° *colder* than yesterday. Tomorrow is expected to be 9° *colder* than today.

Currently:

- 27°
- Clear
- 88% humidity
- 4 mph wind
- 0% cloud cover
- 52 AQI 🟨

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Mon:  0.00"    26 ------------- 43
Tue:  0.00"     28 ----- 34
Wed:  0.00"       30 ---------- 43
Thu:  0.00"        32 ------------- 48
Fri:  0.00"               41 ---------- 54
<b>Sat:  0.00"                  44 ---- 49</b>
<b>Sun:  0.08"                     48 -- 51</b>
Mon:  0.36"                      50 --- 53
Tue:  0.42"              40 ----------- 54
Wed:  0.13"       30 ------- 40
Thu:  0.00"     28 --------- 39
Fri:  0.00"     28 --------- 40
<b>Sat:  0.00"     28 --------- 40</b>
<b>Sun:  0.00"       30 --------- 42</b>
Mon:  0.00"       31 --------- 42</code></pre>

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




