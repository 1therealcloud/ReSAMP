.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN15CAEAudioChannel15IsBufferPlayingEv:near
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
public sub_4f2170
public loc_4f21a7
public loc_4f21b1
.text segment byte public use32 'CODE'
sub_4f2170:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4f21b1
call near ptr _ZN15CAEAudioChannel15IsBufferPlayingEv
test al, al
je short loc_4f21b1
mov eax, dword ptr [esi + 8]
push 1
push 023h
push 0C2C80000h
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f21a7
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
loc_4f21a7:
mov dword ptr [esi + 060074h], 0FFFFFFF9h
loc_4f21b1:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
