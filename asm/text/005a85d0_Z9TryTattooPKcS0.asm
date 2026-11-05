.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern _ZN8CClothes20GetTextureDependencyEi:near
extern atoi:near
extern unk_85a50c:byte
public _Z9TryTattooPKcS0_
public loc_5a85f7
public loc_5a8625
public loc_5a863e
public loc_5a8659
.text segment byte public use32 'CODE'
_Z9TryTattooPKcS0_:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [eax + 0480h]
push esi
push edi
mov edi, offset unk_85a50c
mov esi, ebx
mov ecx, 2
xor edx, edx
repe cmpsb
jne short loc_5a85f7
xor ebx, ebx
loc_5a85f7:
mov eax, dword ptr [esp + 018h]
push eax
call near ptr atoi
add esp, 4
cmp eax, 1
jl short loc_5a8659
cmp eax, 8
jg short loc_5a8659
mov edi, dword ptr [ebp + 4]
xor ecx, ecx
test ebx, ebx
lea esi, [eax + 3]
je short loc_5a8625
push ebx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
mov ecx, eax
loc_5a8625:
push esi
call near ptr _ZN8CClothes20GetTextureDependencyEi
add esp, 4
cmp eax, 0Ah
mov dword ptr [edi + esi*4 + 028h], ecx
je short loc_5a863e
mov dword ptr [edi + eax*4], 0
loc_5a863e:
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr [esp + 8], 0
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
loc_5a8659:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
