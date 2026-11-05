.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern __vector_destructor:near
extern nullsub_23:near
public _ZN15CAESoundManager9TerminateEv
public loc_4efacc
.text segment byte public use32 'CODE'
_ZN15CAESoundManager9TerminateEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 087F4h]
test eax, eax
je short loc_4efacc
mov ecx, dword ptr [eax - 4]
push edi
lea edi, [eax - 4]
push offset nullsub_23
push ecx
push 2
push eax
call near ptr __vector_destructor
push edi
call near ptr _ZdlPv
add esp, 4
pop edi
loc_4efacc:
mov edx, dword ptr [esi + 087F8h]
push edx
call near ptr _ZdlPv
mov eax, dword ptr [esi + 087FCh]
push eax
call near ptr _ZdlPv
add esp, 8
mov dword ptr [esi + 087F4h], 0
mov dword ptr [esi + 087F8h], 0
mov dword ptr [esi + 087FCh], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
