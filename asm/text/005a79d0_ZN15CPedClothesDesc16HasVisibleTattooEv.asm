.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CPedClothesDesc16HasVisibleTattooEv
public loc_5a79d7
public loc_5a79da
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc16HasVisibleTattooEv:
mov eax, dword ptr [ecx + 038h]
test eax, eax
je short loc_5a79da
loc_5a79d7:
mov al, 1
ret
loc_5a79da:
mov eax, dword ptr [ecx + 03Ch]
test eax, eax
jne short loc_5a79d7
mov eax, dword ptr [ecx + 040h]
test eax, eax
jne short loc_5a79d7
mov eax, dword ptr [ecx + 044h]
test eax, eax
jne short loc_5a79d7
mov eax, dword ptr [ecx + 048h]
test eax, eax
jne short loc_5a79d7
mov eax, dword ptr [ecx + 04Ch]
test eax, eax
jne short loc_5a79d7
mov eax, dword ptr [ecx + 050h]
test eax, eax
jne short loc_5a79d7
mov eax, dword ptr [ecx + 054h]
test eax, eax
jne short loc_5a79d7
mov eax, dword ptr [ecx + 058h]
test eax, eax
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
