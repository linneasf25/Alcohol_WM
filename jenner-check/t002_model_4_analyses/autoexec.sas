/* cap input rows for the captured run */
options obs=100;
ods graphics off; /* skip diagnostic plot files */

/* mock twin-pair data standing in for the private twins_alcohol7 dataset (40 pairs, 80 rows) */
libname files2 ".";
data files2.twins_alcohol7;
  length twpair 8 NumZygosity 8;
  do twpair = 1 to 40;
    NumZygosity = mod(twpair, 2);
    pairbase = mod(twpair*7, 11) / 2;
    pairwm = mod(twpair*5, 13) - 6;
    do member = 1 to 2;
      Freq = round(pairbase + (member=2)*mod(twpair*3+member, 3)*0.5 + mod(twpair+member*4, 5)/5, 0.1);
      pair_mean_Freq = pairbase + 0.25;
      pair_dev_Freq = Freq - pair_mean_Freq;
      Total_Drinks_7days = round(Freq*2 + mod(twpair*member, 4));
      days5drinks_last12 = mod(twpair*member*3, 17);
      daysdrunk_last12 = mod(twpair*member*5, 19);
      daysany_last12 = mod(twpair*member*7, 23) + 5;
      Latent_WM = pairwm/8 + (member=2)*0.1*mod(twpair,4) - 0.05*Freq;
      PicSeq_AgeAdj = 100 + pairwm*2 + mod(twpair*member,7) - Freq;
      IWRD = 30 + pairwm/2 + mod(twpair+member,5) - 0.3*Freq;
      IWRD_TOT = IWRD;
      ListSort_AgeAdj = 100 + pairwm + mod(twpair*member*2,9) - 0.5*Freq;
      WM_Task_0bk_Acc = 85 + pairwm/2 + mod(twpair*member,6) - 0.2*Freq;
      WM_Task_2bk_Acc = 70 + pairwm + mod(twpair*member*3,8) - 0.4*Freq;
      ListSort_AgeAdj_z_scores = (ListSort_AgeAdj-100)/10;
      IWRD_z_scores = (IWRD-30)/4;
      PicSeq_AgeAdj_z_scores = (PicSeq_AgeAdj-100)/10;
      WM_Task_0bk_Acc_z_scores = (WM_Task_0bk_Acc-85)/5;
      WM_Task_2bk_Acc_z_scores = (WM_Task_2bk_Acc-70)/8;
      Latent_WM_z_scores = Latent_WM*2;
      output;
    end;
  end;
  drop pairbase pairwm member;
run;
