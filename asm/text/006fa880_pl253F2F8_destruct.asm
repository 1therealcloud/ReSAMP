.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN10CMemoryMgr4FreeEPv:near
extern g2dEffectPluginOffset:byte
public _pl253F2F8_destruct
public loc_6fa890
public loc_6fa8cd
public loc_6fa8f2
public loc_6fa90b
public loc_6fa92d
public loc_6fa93e
public loc_6fa94a
public loc_6fa95a
.text segment byte public use32 'CODE'
_pl253F2F8_destruct:
push ecx
push ebx
push ebp
push esi
xor ebp, ebp
push edi
mov dword ptr [esp + 010h], ebp
xor edi, edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6fa890:
mov ebx, dword ptr [esp + 018h]
mov eax, dword ptr ds:[g2dEffectPluginOffset]
mov esi, dword ptr [eax + ebx*1]
cmp esi, ebp
je near ptr loc_6fa94a
mov ecx, dword ptr [esp + 010h]
cmp ecx, dword ptr [esi]
jae near ptr loc_6fa94a
mov al, byte ptr [edi + esi*1 + 010h]
test al, al
jne short loc_6fa8f2
mov eax, dword ptr [edi + esi*1 + 034h]
cmp eax, ebp
je short loc_6fa8cd
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [edi + esi*1 + 034h], ebp
loc_6fa8cd:
mov eax, dword ptr [edi + esi*1 + 038h]
cmp eax, ebp
lea esi, [edi + esi*1 + 038h]
je short loc_6fa93e
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
mov ecx, dword ptr [esp + 014h]
add esp, 4
inc ecx
mov dword ptr [esi], ebp
mov dword ptr [esp + 010h], ecx
add edi, 040h
jmp short loc_6fa890
loc_6fa8f2:
cmp al, 7
jne short loc_6fa93e
mov eax, dword ptr [edi + esi*1 + 02Ch]
cmp eax, ebp
je short loc_6fa90b
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
mov dword ptr [edi + esi*1 + 02Ch], ebp
loc_6fa90b:
lea ebx, [edi + esi*1 + 030h]
mov esi, dword ptr [ebx]
cmp esi, ebp
je short loc_6fa93e
mov ebp, dword ptr [esi + 4]
test ebp, ebp
je short loc_6fa92d
push 0
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push ebp
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_6fa92d:
push esi
call near ptr _Z15RpAtomicDestroyP8RpAtomic
add esp, 4
mov dword ptr [ebx], 0
xor ebp, ebp
loc_6fa93e:
inc dword ptr [esp + 010h]
add edi, 040h
jmp near ptr loc_6fa890
loc_6fa94a:
mov eax, dword ptr [eax + ebx*1]
cmp eax, ebp
je short loc_6fa95a
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_6fa95a:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
