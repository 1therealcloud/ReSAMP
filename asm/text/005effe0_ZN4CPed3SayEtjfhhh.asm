.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity11AddSayEventEisjfhhh:near
public _ZN4CPed3SayEtjfhhh
public loc_5f0013
.text segment byte public use32 'CODE'
_ZN4CPed3SayEtjfhhh:
mov eax, dword ptr [esp + 4]
test ax, ax
je short loc_5f0013
mov edx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 018h]
push edx
push eax
push 034h
add ecx, 0294h
call near ptr _ZN23CAEPedSpeechAudioEntity11AddSayEventEisjfhhh
ret 018h
loc_5f0013:
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
ret 018h
db 090h,090h,090h,090h,090h,090h
.text ends
end
