.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__IsProcessorFeaturePresent@4:byte
extern aDisabled3dxpsg:byte
extern aDisablepsgp:byte
extern sub_781898:near
extern sub_7819ca:near
extern sub_7ac441:near
extern sub_7ac5e2:near
extern sub_7ac82a:near
extern sub_7acf59:near
extern unk_8d7490:byte
extern unk_8d75b0:byte
extern unk_8d88c0:byte
public _D3DXCpuOptimizations@4
public loc_781ab2
public loc_781afb
public loc_781b15
public loc_781b43
public loc_781b5e
public loc_781b76
public loc_781b77
public loc_781b78
.text segment byte public use32 'CODE'
_D3DXCpuOptimizations@4:
push ebp
mov ebp, esp
push ecx
push ecx
cmp dword ptr [ebp + 8], 0
push esi
push edi
jne short loc_781ab2
push 047h
pop ecx
mov esi, offset unk_8d75b0
mov edi, offset unk_8d7490
mov dword ptr ds:[unk_8d88c0], 0FFFFh
rep movsd
jmp near ptr loc_781b78
loc_781ab2:
cmp dword ptr ds:[unk_8d88c0], 0FFFFh
jne near ptr loc_781b78
and dword ptr ds:[unk_8d88c0], 0
push ebx
push 047h
pop ecx
mov ebx, offset unk_8d7490
mov esi, offset unk_8d75b0
mov edi, ebx
push ebx
rep movsd
call near ptr sub_7acf59
push 4
pop esi
push esi
lea eax, [ebp + 8]
push eax
push offset aDisablepsgp
push esi
call near ptr sub_781898
test eax, eax
jne short loc_781afb
and dword ptr [ebp + 8], eax
loc_781afb:
push esi
lea eax, [ebp - 4]
push eax
push offset aDisabled3dxpsg
push esi
call near ptr sub_781898
test eax, eax
je short loc_781b15
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp + 8], eax
loc_781b15:
cmp dword ptr [ebp + 8], 1
je short loc_781b77
mov esi, dword ptr ds:[__imp__IsProcessorFeaturePresent@4]
push 2
pop edi
cmp dword ptr [ebp + 8], edi
je short loc_781b43
push 7
call esi
test eax, eax
je short loc_781b43
push ebx
call near ptr sub_7ac82a
mov dword ptr ds:[unk_8d88c0], 1
jmp short loc_781b76
loc_781b43:
call near ptr sub_7819ca
and eax, 8
mov dword ptr [ebp - 8], eax
je short loc_781b5e
push ebx
call near ptr sub_7ac5e2
mov dword ptr ds:[unk_8d88c0], edi
jmp short loc_781b76
loc_781b5e:
push 6
call esi
test eax, eax
je short loc_781b77
push ebx
call near ptr sub_7ac441
mov dword ptr ds:[unk_8d88c0], 3
loc_781b76:
pop ecx
loc_781b77:
pop ebx
loc_781b78:
mov eax, dword ptr ds:[unk_8d88c0]
pop edi
pop esi
leave
ret 4
.text ends
end
