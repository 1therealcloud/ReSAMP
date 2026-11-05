.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6988E0
public loc_698936
public loc_69896c
.text segment byte public use32 'CODE'
_sub_6988E0:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push ebx
movzx ebx, word ptr [ecx]
push ebp
push esi
push edi
movzx edi, word ptr [ecx + 2]
lea eax, [ebx + ebx*2]
lea esi, [edx + eax*4 + 8]
lea eax, [edi + edi*2]
lea ebp, [edx + eax*4 + 8]
fld dword ptr [esi]
fcomp dword ptr [ebp]
fnstsw ax
test ah, 5
jp short loc_698936
movzx eax, word ptr [ecx + 4]
fld dword ptr [esi]
lea eax, [eax + eax*2]
fcomp dword ptr [edx + eax*4 + 8]
fnstsw ax
test ah, 5
jp short loc_698936
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx], edi
movzx eax, word ptr [ecx + 4]
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
mov dword ptr [ecx], eax
pop ebx
ret
loc_698936:
fld dword ptr [ebp]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jp short loc_69896c
movzx eax, word ptr [ecx + 4]
fld dword ptr [ebp]
lea eax, [eax + eax*2]
fcomp dword ptr [edx + eax*4 + 8]
fnstsw ax
test ah, 5
jp short loc_69896c
mov edx, dword ptr [esp + 01Ch]
pop edi
mov dword ptr [edx], ebx
movzx eax, word ptr [ecx + 4]
mov ecx, dword ptr [esp + 01Ch]
pop esi
pop ebp
mov dword ptr [ecx], eax
pop ebx
ret
loc_69896c:
mov edx, dword ptr [esp + 01Ch]
pop edi
mov dword ptr [edx], ebx
movzx eax, word ptr [ecx + 2]
mov ecx, dword ptr [esp + 01Ch]
pop esi
pop ebp
mov dword ptr [ecx], eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
