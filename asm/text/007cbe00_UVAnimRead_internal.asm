.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimAnimationCreate:near
extern _RwEngineInstance:byte
extern __rpUVAnimLinearInterpolatorInfo:byte
extern strncpy:near
extern sub_7cc810:near
extern unk_c978f4:byte
public _UVAnimRead_internal
public loc_7cbf14
.text segment byte public use32 'CODE'
_UVAnimRead_internal:
mov eax, dword ptr ds:[__rpUVAnimLinearInterpolatorInfo]
sub esp, 040h
push ebx
push esi
push edi
xor ebx, ebx
push 03F800000h
push ebx
push 2
push eax
call near ptr _RtAnimAnimationCreate
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_7cbf14
mov ecx, dword ptr ds:[unk_c978f4]
mov edx, dword ptr ds:[_RwEngineInstance]
push 030135h
push ecx
call dword ptr [edx + 0144h]
mov edi, eax
add esp, 8
test edi, edi
je near ptr loc_7cbf14
mov eax, dword ptr [esp + 050h]
push 020h
push eax
push edi
call near ptr strncpy
lea ecx, [edi + 020h]
mov byte ptr [edi + 01Fh], bl
add esp, 0Ch
mov dword ptr [ecx], ebx
mov dword ptr [edi + 040h], 1
mov dword ptr [esi + 014h], edi
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esi + 010h]
mov ebx, dword ptr [edx + 8]
or eax, 020003h
mov dword ptr [esp + 018h], eax
lea eax, [esp + 0Ch]
push eax
push 0
push 0
push edi
push esi
add ebx, edi
mov dword ptr [esp + 048h], 03F800000h
mov dword ptr [esp + 034h], 03F800000h
mov dword ptr [esp + 020h], 03F800000h
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 050h], 0
call near ptr sub_7cc810
lea ecx, [esp + 020h]
push ecx
push 03F800000h
push edi
push ebx
push esi
call near ptr sub_7cc810
add esp, 028h
mov eax, esi
pop edi
pop esi
pop ebx
add esp, 040h
ret
loc_7cbf14:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 040h
ret
db 090h,090h,090h
.text ends
end
