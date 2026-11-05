.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_667690:near
extern sub_63a040:near
public _sub_66E0C0
public loc_66e0fc
public loc_66e13d
.text segment byte public use32 'CODE'
_sub_66E0C0:
mov al, byte ptr [esp + 010h]
push ebx
push esi
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
push edi
mov edi, dword ptr [esp + 010h]
mov esi, ecx
jne short loc_66e0fc
mov ecx, dword ptr [esi + 020h]
push edi
call near ptr _sub_667690
test al, al
je short loc_66e0fc
fld dword ptr [esi + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 044h
jp short loc_66e0fc
fld dword ptr [esi + 01Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 044h
jnp short loc_66e13d
loc_66e0fc:
mov ecx, dword ptr [esi + 020h]
push edi
call near ptr sub_63a040
mov edx, dword ptr [esi + 028h]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
or edx, 2
mov dword ptr [esi + 018h], eax
mov eax, edx
test al, 8
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 028h], edx
je short loc_66e13d
and eax, 0FFFFFFDFh
or eax, 040h
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 028h], eax
loc_66e13d:
pop edi
pop esi
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
