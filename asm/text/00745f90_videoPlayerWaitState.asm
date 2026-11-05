.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern mediaControl:byte
public _videoPlayerWaitState
public loc_745f95
.text segment byte public use32 'CODE'
_videoPlayerWaitState:
push esi
mov esi, dword ptr [esp + 8]
loc_745f95:
mov eax, dword ptr ds:[mediaControl]
mov ecx, dword ptr [eax]
lea edx, [esp + 8]
push edx
push 0Ah
push eax
call dword ptr [ecx + 028h]
cmp esi, dword ptr [esp + 8]
jne short loc_745f95
pop esi
ret
db 090h
.text ends
end
