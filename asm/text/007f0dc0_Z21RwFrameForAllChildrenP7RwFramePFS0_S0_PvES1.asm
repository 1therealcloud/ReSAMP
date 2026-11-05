.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
public loc_7f0dda
public loc_7f0df1
.text segment byte public use32 'CODE'
_Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov eax, dword ptr [ebp + 098h]
test eax, eax
je short loc_7f0df1
mov edi, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
loc_7f0dda:
mov esi, dword ptr [eax + 09Ch]
push edi
push eax
call ebx
add esp, 8
test eax, eax
je short loc_7f0df1
test esi, esi
mov eax, esi
jne short loc_7f0dda
loc_7f0df1:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
