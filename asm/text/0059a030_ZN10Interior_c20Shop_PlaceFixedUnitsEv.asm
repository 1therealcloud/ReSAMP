.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c14SetTilesStatusEiiiiih:near
extern _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity:near
extern _rand:near
extern sub_599ef0:near
public _ZN10Interior_c20Shop_PlaceFixedUnitsEv
public loc_59a08d
public loc_59a091
public loc_59a098
public loc_59a0a3
public loc_59a0d4
.text segment byte public use32 'CODE'
_ZN10Interior_c20Shop_PlaceFixedUnitsEv:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov al, byte ptr [eax + 5]
cmp al, 0FFh
je near ptr loc_59a0d4
push 0
push 7
push 1
movsx ecx, al
push 2
dec ecx
push 0
push ecx
mov ecx, esi
call near ptr _ZN10Interior_c14SetTilesStatusEiiiiih
mov eax, dword ptr [esi + 014h]
movsx ecx, byte ptr [eax + 5]
movzx eax, byte ptr [eax + 2]
sub eax, ecx
sub eax, 2
cmp eax, 6
lea edx, [ecx - 2]
jl short loc_59a091
cmp edx, 6
jl short loc_59a08d
call near ptr _rand
cmp eax, 03FFFh
setl dl
mov byte ptr [esp + 4], dl
mov eax, dword ptr [esp + 4]
push eax
jmp short loc_59a098
loc_59a08d:
push 0
jmp short loc_59a098
loc_59a091:
cmp edx, 6
jl short loc_59a0a3
push 1
loc_59a098:
mov ecx, esi
call near ptr sub_599ef0
mov dword ptr [esp + 4], eax
loc_59a0a3:
fild dword ptr [esp + 4]
push edi
push 0
push 0
fstp dword ptr [esp + 010h]
push 040000000h
mov edi, dword ptr [esp + 014h]
push edi
push 9
mov ecx, esi
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
push 0
push 2
push 0
push edi
push 0Ah
mov ecx, esi
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
pop edi
loc_59a0d4:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
