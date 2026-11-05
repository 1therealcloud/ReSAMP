.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _RwStreamWriteReal:near
extern __rwStreamWriteVersionedChunkHeader:near
public _RtAnimAnimationStreamWrite
public loc_7cd457
public loc_7cd46d
public loc_7cd484
public loc_7cd49b
public loc_7cd4b2
.text segment byte public use32 'CODE'
_RtAnimAnimationStreamWrite:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
push esi
mov eax, dword ptr [esi]
mov dword ptr [esp + 0Ch], 0100h
call dword ptr [eax + 028h]
mov edi, dword ptr [esp + 018h]
add eax, 014h
push 0FFFFh
push 036003h
push eax
push 01Bh
push edi
call near ptr __rwStreamWriteVersionedChunkHeader
lea ecx, [esp + 020h]
push 4
push ecx
push edi
call near ptr _RwStreamWriteInt32
add esp, 024h
test eax, eax
jne short loc_7cd457
pop edi
pop esi
pop ecx
ret
loc_7cd457:
mov edx, dword ptr [esi]
push 4
push edx
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd46d
pop edi
pop esi
pop ecx
ret
loc_7cd46d:
lea eax, [esi + 4]
push 4
push eax
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd484
pop edi
pop esi
pop ecx
ret
loc_7cd484:
lea ecx, [esi + 8]
push 4
push ecx
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7cd49b
pop edi
pop esi
pop ecx
ret
loc_7cd49b:
lea edx, [esi + 0Ch]
push 4
push edx
push edi
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
jne short loc_7cd4b2
pop edi
pop esi
pop ecx
ret
loc_7cd4b2:
mov eax, dword ptr [esi]
push edi
push esi
call dword ptr [eax + 024h]
add esp, 8
mov eax, 1
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
