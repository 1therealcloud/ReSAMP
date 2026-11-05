.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMatrixLinkD2Ev:near
extern _ZdlPv:near
extern __vector_destructor:near
public _sub_54E990
public loc_54e9bc
.text segment byte public use32 'CODE'
_sub_54E990:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 01F8h]
test eax, eax
je short loc_54e9bc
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
loc_54e9bc:
mov dword ptr [edi + 01F8h], 0
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
