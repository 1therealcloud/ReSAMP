.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aScal:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
public sub_7dd3a0
public loc_7dd3ad
public loc_7dd3c1
public loc_7dd48b
public loc_7dd4b8
.text segment byte public use32 'CODE'
sub_7dd3a0:
mov eax, dword ptr [esp + 0Ch]
lea edx, [esp - 040h]
sub esp, 040h
sub edx, eax
loc_7dd3ad:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_7dd3ad
mov eax, dword ptr [esp + 050h]
lea edx, [esp + 020h]
sub edx, eax
loc_7dd3c1:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_7dd3c1
push esi
push edi
lea edi, [esp + 028h]
or ecx, 0FFFFFFFFh
xor eax, eax
mov esi, dword ptr [esp + 04Ch]
repne scasb
not ecx
dec ecx
lea edi, [esp + 8]
mov edx, ecx
or ecx, 0FFFFFFFFh
repne scasb
not ecx
dec ecx
push 4
lea eax, [edx + ecx*1 + 2]
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 058h], cl
mov byte ptr [esp + 059h], dl
mov ecx, eax
lea edx, [esp + 058h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 062h], cl
mov byte ptr [esp + 063h], al
call near ptr sub_7d2be0
push 4
push offset aScal
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aScal
push esi
call near ptr sub_7d2e30
lea eax, [esp + 078h]
push 1
push eax
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 084h]
push 1
push ecx
push esi
call near ptr sub_7d2be0
lea edi, [esp + 048h]
or ecx, 0FFFFFFFFh
xor eax, eax
add esp, 040h
repne scasb
not ecx
dec ecx
mov edi, ecx
inc edi
je short loc_7dd48b
lea edx, [esp + 8]
push edi
push edx
push esi
call near ptr sub_7d2e30
lea eax, [esp + 014h]
push edi
push eax
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dd48b:
lea edi, [esp + 028h]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
mov edi, ecx
je short loc_7dd4b8
lea ecx, [esp + 028h]
push edi
push ecx
push esi
call near ptr sub_7d2e30
lea edx, [esp + 034h]
push edi
push edx
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dd4b8:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 058h], cl
mov byte ptr [esp + 059h], dl
mov ecx, eax
lea edx, [esp + 058h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 062h], cl
mov byte ptr [esp + 063h], al
call near ptr sub_7d2be0
add esp, 0Ch
pop edi
pop esi
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
