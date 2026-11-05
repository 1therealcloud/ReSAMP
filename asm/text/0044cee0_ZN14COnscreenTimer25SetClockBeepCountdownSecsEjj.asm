.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14COnscreenTimer25SetClockBeepCountdownSecsEjj
public loc_44cef0
public loc_44cef7
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer25SetClockBeepCountdownSecsEjj:
mov edx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov eax, 4
mov edi, edi
loc_44cef0:
cmp dword ptr [ecx], esi
jne short loc_44cef7
mov dword ptr [ecx + 03Ch], edx
loc_44cef7:
add ecx, 040h
dec eax
jne short loc_44cef0
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
