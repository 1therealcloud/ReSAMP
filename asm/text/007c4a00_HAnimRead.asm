.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorCreate:near
extern _RwEngineInstance:byte
extern _RwStreamReadInt32:near
extern unk_c9b8c8:byte
extern unk_c9b8cc:byte
public _HAnimRead
public loc_7c4a37
public loc_7c4a4b
public loc_7c4a63
public loc_7c4a7f
public loc_7c4aa7
public loc_7c4abb
public loc_7c4ac5
public loc_7c4b2a
public loc_7c4b54
public loc_7c4b7d
public loc_7c4bd1
public loc_7c4bd8
.text segment byte public use32 'CODE'
_HAnimRead:
sub esp, 0Ch
mov eax, dword ptr ds:[unk_c9b8c8]
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 020h]
push esi
push edi
lea ecx, [esp + 020h]
push 4
lea esi, [eax + ebp*1]
push ecx
push ebx
mov dword ptr [esp + 024h], esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c4a37
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7c4a37:
cmp dword ptr [esp + 020h], 0100h
je short loc_7c4a4b
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0Ch
ret
loc_7c4a4b:
push 4
push esi
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c4a63
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7c4a63:
lea edx, [esp + 028h]
push 4
push edx
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c4a7f
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7c4a7f:
mov eax, dword ptr [esp + 028h]
test eax, eax
jle near ptr loc_7c4bd8
lea eax, [esp + 014h]
push 4
push eax
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c4aa7
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7c4aa7:
lea ecx, [esp + 010h]
push 4
push ecx
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7c4ac5
loc_7c4abb:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0Ch
ret
loc_7c4ac5:
mov edx, dword ptr ds:[unk_c9b8cc]
mov eax, dword ptr ds:[_RwEngineInstance]
push 03011Eh
push edx
call dword ptr [eax + 0144h]
mov esi, eax
mov ecx, 9
xor eax, eax
mov edi, esi
rep stosd
xor edi, edi
add esp, 8
cmp esi, edi
je near ptr loc_7c4bd1
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 028h]
push ecx
push edx
call near ptr _RtAnimInterpolatorCreate
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi], eax
mov dword ptr [esi + 014h], ebp
mov ecx, dword ptr [esp + 030h]
add esp, 8
test al, 2
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 018h], esi
je short loc_7c4b2a
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edi
jmp short loc_7c4b54
loc_7c4b2a:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 6
add edx, 0Fh
push 03011Eh
push edx
call dword ptr [eax + 0134h]
lea ecx, [eax + 0Fh]
add esp, 8
and ecx, 0FFFFFFF0h
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 8], ecx
loc_7c4b54:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 4
push 03011Eh
push edx
call dword ptr [eax + 0134h]
mov dword ptr [esi + 010h], eax
mov edi, eax
mov eax, dword ptr [esi + 4]
add esp, 8
xor ebp, ebp
test eax, eax
jle short loc_7c4bd1
loc_7c4b7d:
push 4
push edi
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_7c4abb
lea ecx, [edi + 4]
push 4
push ecx
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_7c4abb
lea edx, [edi + 8]
push 4
push edx
push ebx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_7c4abb
mov dword ptr [edi + 0Ch], 0
mov eax, dword ptr [esi + 4]
add edi, 010h
inc ebp
cmp ebp, eax
jl short loc_7c4b7d
loc_7c4bd1:
mov eax, dword ptr [esp + 018h]
mov dword ptr [eax + 4], esi
loc_7c4bd8:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
