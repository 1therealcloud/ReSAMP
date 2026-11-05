.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
extern aAb:byte
extern aRb_0:byte
extern aWb_0:byte
extern unk_c9792c:byte
public _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
public loc_7ecf46
public loc_7ecf6c
public loc_7ecf97
public loc_7ecfb9
public loc_7ecfcd
public loc_7ecfe0
public loc_7ecff2
public loc_7ecffc
public loc_7ecffe
public loc_7ed000
public loc_7ed008
public loc_7ed02b
public loc_7ed054
public loc_7ed06d
public loc_7ed07a
public loc_7ed093
public loc_7ed0a6
public loc_7ed0c7
public loc_7ed0d4
.text segment byte public use32 'CODE'
_Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9792c]
sub esp, 020h
mov edx, dword ptr [ecx + eax*1]
push ebx
push ebp
push esi
push edi
push 030404h
push edx
call dword ptr [eax + 0144h]
mov ebx, eax
xor edi, edi
add esp, 8
cmp ebx, edi
db 0Fh,084h,0E8h,00h,00h,00h ; je 0x7ed008
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 038h]
mov dword ptr [ebx], ecx
dec ecx
mov ebp, 1
cmp ecx, 3
mov dword ptr [ebx + 4], eax
mov dword ptr [ebx + 020h], ebp
db 0Fh,087h,067h,01h,00h,00h ; ja 0x7ed0a6
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7ed0d4]
dd offset loc_7ed0d4
loc_7ecf46:
mov esi, dword ptr [esp + 03Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [eax + 0ECh]
add esp, 4
cmp eax, -1
je near ptr loc_7ed008
mov dword ptr [ebx + 0Ch], esi
mov esi, ebx
jmp near ptr loc_7ed000
loc_7ecf6c:
mov edi, dword ptr [esp + 03Ch]
xor esi, esi
dec eax
je short loc_7ecfe0
dec eax
je short loc_7ecfcd
dec eax
je short loc_7ecfb9
push 0Dh
mov dword ptr [esp + 014h], ebp
call near ptr _Z8_rwerroriz
lea ecx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ecf97:
push edi
push 080000002h
mov dword ptr [esp + 020h], ebp
call near ptr _Z8_rwerroriz
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
jmp short loc_7ecffe
loc_7ecfb9:
mov edx, dword ptr ds:[_RwEngineInstance]
push offset aAb
push edi
call dword ptr [edx + 0C8h]
jmp short loc_7ecff2
loc_7ecfcd:
mov eax, dword ptr ds:[_RwEngineInstance]
push offset aWb_0
push edi
call dword ptr [eax + 0C8h]
jmp short loc_7ecff2
loc_7ecfe0:
mov ecx, dword ptr ds:[_RwEngineInstance]
push offset aRb_0
push edi
call dword ptr [ecx + 0C8h]
loc_7ecff2:
add esp, 8
test eax, eax
je short loc_7ecf97
mov dword ptr [ebx + 0Ch], eax
loc_7ecffc:
mov esi, ebx
loc_7ecffe:
xor edi, edi
loc_7ed000:
cmp esi, edi
jne near ptr loc_7ed0c7
loc_7ed008:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9792c]
push ebx
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7ed02b:
xor esi, esi
dec eax
je short loc_7ed07a
dec eax
je short loc_7ed06d
dec eax
je short loc_7ed054
push 0Dh
mov dword ptr [esp + 024h], ebp
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 028h], eax
lea eax, [esp + 024h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
jmp short loc_7ed000
loc_7ed054:
mov eax, dword ptr [esp + 03Ch]
mov esi, ebx
mov ecx, dword ptr [eax + 4]
mov dword ptr [ebx + 0Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [ebx + 010h], edx
mov eax, dword ptr [eax]
mov dword ptr [ebx + 014h], eax
jmp short loc_7ed000
loc_7ed06d:
mov dword ptr [ebx + 0Ch], edi
mov dword ptr [ebx + 010h], edi
mov dword ptr [ebx + 014h], edi
mov esi, ebx
jmp short loc_7ed000
loc_7ed07a:
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ebx + 0Ch], edi
mov esi, ebx
mov ecx, dword ptr [eax + 4]
mov dword ptr [ebx + 010h], ecx
mov edx, dword ptr [eax]
mov dword ptr [ebx + 014h], edx
jmp near ptr loc_7ed000
loc_7ed093:
mov esi, dword ptr [esp + 03Ch]
lea edi, [ebx + 0Ch]
mov ecx, 5
rep movsd
jmp near ptr loc_7ecffc
loc_7ed0a6:
push 0Eh
mov dword ptr [esp + 02Ch], ebp
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 030h], eax
lea eax, [esp + 02Ch]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
jmp near ptr loc_7ed008
loc_7ed0c7:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
add esp, 020h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7ed0d4:
dd offset loc_7ecf46
dd offset loc_7ecf6c
dd offset loc_7ed02b
dd offset loc_7ed093
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
