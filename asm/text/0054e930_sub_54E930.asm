.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMatrixLinkD2Ev:near
extern _ZdlPv:near
extern __vector_destructor:near
public _sub_54E930
public loc_54e960
public loc_54e968
public loc_54e97d
.text segment byte public use32 'CODE'
_sub_54E930:
push ebx
mov bl, byte ptr [esp + 8]
test bl, 2
push esi
mov esi, ecx
je short loc_54e968
mov eax, dword ptr [esi - 4]
push edi
push offset _ZN11CMatrixLinkD2Ev
lea edi, [esi - 4]
push eax
push 054h
push esi
call near ptr __vector_destructor
test bl, 1
je short loc_54e960
push edi
call near ptr _ZdlPv
add esp, 4
loc_54e960:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_54e968:
mov ecx, esi
call near ptr _ZN11CMatrixLinkD2Ev
test bl, 1
je short loc_54e97d
push esi
call near ptr _ZdlPv
add esp, 4
loc_54e97d:
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
