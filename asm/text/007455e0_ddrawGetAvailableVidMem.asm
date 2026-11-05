.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DirectDrawCreateEx:near
extern IID_IDirectDraw7:byte
public _ddrawGetAvailableVidMem
public loc_74563d
.text segment byte public use32 'CODE'
_ddrawGetAvailableVidMem:
sub esp, 014h
push 0
push offset IID_IDirectDraw7
lea eax, [esp + 8]
push eax
push 0
call near ptr DirectDrawCreateEx
test eax, eax
jl short loc_74563d
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
xor ecx, ecx
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 01Ch]
push esi
push ecx
mov ecx, dword ptr [esp + 020h]
push ecx
lea ecx, [esp + 010h]
push ecx
mov dword ptr [esp + 014h], 04000h
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 05Ch]
mov esi, eax
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
mov eax, esi
pop esi
loc_74563d:
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
