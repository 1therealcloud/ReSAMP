.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMatrixLinkD2Ev:near
extern _ZdlPv:near
extern __vector_destructor:near
extern unk_b74480:byte
public _ZN10CPlaceable19ShutdownMatrixArrayEv
public loc_54eff8
.text segment byte public use32 'CODE'
_ZN10CPlaceable19ShutdownMatrixArrayEv:
mov eax, dword ptr ds:[unk_b74480]
test eax, eax
je short loc_54eff8
mov ecx, dword ptr [eax - 4]
push esi
lea esi, [eax - 4]
push offset _ZN11CMatrixLinkD2Ev
push ecx
push 054h
push eax
call near ptr __vector_destructor
push esi
call near ptr _ZdlPv
add esp, 4
pop esi
loc_54eff8:
mov dword ptr ds:[unk_b74480], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
