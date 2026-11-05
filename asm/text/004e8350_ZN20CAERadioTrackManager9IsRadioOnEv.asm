.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CAERadioTrackManager9IsRadioOnEv
public loc_4e836c
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager9IsRadioOnEv:
cmp dword ptr [ecx + 068h], 7
jne short loc_4e836c
cmp byte ptr [ecx], 0
jne short loc_4e836c
mov eax, dword ptr [ecx + 06Ch]
test eax, eax
jne short loc_4e836c
mov eax, dword ptr [ecx + 070h]
test eax, eax
jne short loc_4e836c
xor al, al
ret
loc_4e836c:
mov al, 1
ret
db 090h
.text ends
end
