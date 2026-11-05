.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9AtomicDefaultInstanceCallback:near
public _D3D9AtomicDefaultReinstanceCallback
public loc_75828b
public loc_7582b6
public loc_7582bd
.text segment byte public use32 'CODE'
_D3D9AtomicDefaultReinstanceCallback:
mov ecx, dword ptr [esp + 4]
push edi
mov edi, dword ptr [ecx + 018h]
cmp dword ptr [edi + 018h], 1
je short loc_7582bd
test byte ptr [ecx + 04Ch], 1
jne short loc_75828b
cmp word ptr [edi + 0Ch], 0
je short loc_7582b6
loc_75828b:
mov ax, word ptr [edi + 0Ch]
push esi
mov esi, eax
or al, 6
mov word ptr [edi + 0Ch], ax
mov eax, dword ptr [esp + 010h]
add eax, 018h
push 1
push eax
push ecx
and esi, 0FFFFh
call near ptr _D3D9AtomicDefaultInstanceCallback
add esp, 0Ch
mov word ptr [edi + 0Ch], si
pop esi
loc_7582b6:
mov eax, 1
pop edi
ret
loc_7582bd:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_7582b6
mov edx, dword ptr [esp + 0Ch]
push 1
add edx, 018h
push edx
push ecx
call eax
add esp, 0Ch
test eax, eax
jne short loc_7582b6
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
