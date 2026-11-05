.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CProfile15ms_afMaxEndTimeE:byte
extern _ZN8CProfile22ms_afMaxCumulativeTimeE:byte
extern unk_b744e4:byte
extern unk_b744e8:byte
extern unk_b744ec:byte
extern unk_b744f0:byte
extern unk_b744f4:byte
extern unk_b744f8:byte
extern unk_b74500:byte
extern unk_b74504:byte
extern unk_b74508:byte
extern unk_b7450c:byte
extern unk_b74510:byte
extern unk_b74514:byte
extern unk_b74550:byte
extern unk_b74554:byte
extern unk_b74558:byte
extern unk_b7455c:byte
extern unk_b74560:byte
extern unk_b74564:byte
extern unk_b74568:byte
extern unk_b7456c:byte
extern unk_b74570:byte
extern unk_b74574:byte
extern unk_b74578:byte
extern unk_b7457c:byte
extern unk_b74580:byte
extern unk_b74584:byte
public _ZN8CProfile11ShowResultsEv
public loc_551e8b
public loc_551e91
public loc_551eb2
public loc_551eb8
public loc_551ed9
public loc_551edf
public loc_551f00
public loc_551f06
public loc_551f27
public loc_551f2d
public loc_551f4e
public loc_551f54
public loc_551f75
public loc_551f7b
public loc_551f9c
public loc_551fa2
public loc_551fc3
public loc_551fc9
public loc_551fea
public loc_551ff0
public loc_552011
public loc_552017
public loc_552038
public loc_55203e
public loc_55205f
public loc_552065
public loc_552089
.text segment byte public use32 'CODE'
_ZN8CProfile11ShowResultsEv:
fld dword ptr ds:[unk_b7456c]
fcomp dword ptr ds:[_ZN8CProfile15ms_afMaxEndTimeE]
fnstsw ax
test ah, 041h
jne short loc_551e8b
fld dword ptr ds:[unk_b7456c]
jmp short loc_551e91
loc_551e8b:
fld dword ptr ds:[_ZN8CProfile15ms_afMaxEndTimeE]
loc_551e91:
fstp dword ptr ds:[_ZN8CProfile15ms_afMaxEndTimeE]
fld dword ptr ds:[unk_b74550]
fcomp dword ptr ds:[_ZN8CProfile22ms_afMaxCumulativeTimeE]
fnstsw ax
test ah, 041h
jne short loc_551eb2
fld dword ptr ds:[unk_b74550]
jmp short loc_551eb8
loc_551eb2:
fld dword ptr ds:[_ZN8CProfile22ms_afMaxCumulativeTimeE]
loc_551eb8:
fstp dword ptr ds:[_ZN8CProfile22ms_afMaxCumulativeTimeE]
fld dword ptr ds:[unk_b74570]
fcomp dword ptr ds:[unk_b74500]
fnstsw ax
test ah, 041h
jne short loc_551ed9
fld dword ptr ds:[unk_b74570]
jmp short loc_551edf
loc_551ed9:
fld dword ptr ds:[unk_b74500]
loc_551edf:
fstp dword ptr ds:[unk_b74500]
fld dword ptr ds:[unk_b74554]
fcomp dword ptr ds:[unk_b744e4]
fnstsw ax
test ah, 041h
jne short loc_551f00
fld dword ptr ds:[unk_b74554]
jmp short loc_551f06
loc_551f00:
fld dword ptr ds:[unk_b744e4]
loc_551f06:
fstp dword ptr ds:[unk_b744e4]
fld dword ptr ds:[unk_b74574]
fcomp dword ptr ds:[unk_b74504]
fnstsw ax
test ah, 041h
jne short loc_551f27
fld dword ptr ds:[unk_b74574]
jmp short loc_551f2d
loc_551f27:
fld dword ptr ds:[unk_b74504]
loc_551f2d:
fstp dword ptr ds:[unk_b74504]
fld dword ptr ds:[unk_b74558]
fcomp dword ptr ds:[unk_b744e8]
fnstsw ax
test ah, 041h
jne short loc_551f4e
fld dword ptr ds:[unk_b74558]
jmp short loc_551f54
loc_551f4e:
fld dword ptr ds:[unk_b744e8]
loc_551f54:
fstp dword ptr ds:[unk_b744e8]
fld dword ptr ds:[unk_b74578]
fcomp dword ptr ds:[unk_b74508]
fnstsw ax
test ah, 041h
jne short loc_551f75
fld dword ptr ds:[unk_b74578]
jmp short loc_551f7b
loc_551f75:
fld dword ptr ds:[unk_b74508]
loc_551f7b:
fstp dword ptr ds:[unk_b74508]
fld dword ptr ds:[unk_b7455c]
fcomp dword ptr ds:[unk_b744ec]
fnstsw ax
test ah, 041h
jne short loc_551f9c
fld dword ptr ds:[unk_b7455c]
jmp short loc_551fa2
loc_551f9c:
fld dword ptr ds:[unk_b744ec]
loc_551fa2:
fstp dword ptr ds:[unk_b744ec]
fld dword ptr ds:[unk_b7457c]
fcomp dword ptr ds:[unk_b7450c]
fnstsw ax
test ah, 041h
jne short loc_551fc3
fld dword ptr ds:[unk_b7457c]
jmp short loc_551fc9
loc_551fc3:
fld dword ptr ds:[unk_b7450c]
loc_551fc9:
fstp dword ptr ds:[unk_b7450c]
fld dword ptr ds:[unk_b74560]
fcomp dword ptr ds:[unk_b744f0]
fnstsw ax
test ah, 041h
jne short loc_551fea
fld dword ptr ds:[unk_b74560]
jmp short loc_551ff0
loc_551fea:
fld dword ptr ds:[unk_b744f0]
loc_551ff0:
fstp dword ptr ds:[unk_b744f0]
fld dword ptr ds:[unk_b74580]
fcomp dword ptr ds:[unk_b74510]
fnstsw ax
test ah, 041h
jne short loc_552011
fld dword ptr ds:[unk_b74580]
jmp short loc_552017
loc_552011:
fld dword ptr ds:[unk_b74510]
loc_552017:
fstp dword ptr ds:[unk_b74510]
fld dword ptr ds:[unk_b74564]
fcomp dword ptr ds:[unk_b744f4]
fnstsw ax
test ah, 041h
jne short loc_552038
fld dword ptr ds:[unk_b74564]
jmp short loc_55203e
loc_552038:
fld dword ptr ds:[unk_b744f4]
loc_55203e:
fstp dword ptr ds:[unk_b744f4]
fld dword ptr ds:[unk_b74584]
fcomp dword ptr ds:[unk_b74514]
fnstsw ax
test ah, 041h
jne short loc_55205f
fld dword ptr ds:[unk_b74584]
jmp short loc_552065
loc_55205f:
fld dword ptr ds:[unk_b74514]
loc_552065:
fstp dword ptr ds:[unk_b74514]
fld dword ptr ds:[unk_b74568]
fcomp dword ptr ds:[unk_b744f8]
fnstsw ax
test ah, 041h
jne short loc_552089
mov eax, dword ptr ds:[unk_b74568]
mov dword ptr ds:[unk_b744f8], eax
ret
loc_552089:
mov ecx, dword ptr ds:[unk_b744f8]
mov dword ptr ds:[unk_b744f8], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
