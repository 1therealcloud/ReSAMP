.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _rand:near
extern sub_611760:near
extern sub_632190:near
extern sub_638290:near
extern unk_858b14:byte
extern unk_859024:byte
extern unk_86e668:byte
public CTaskComplexSunbathe__m24
public loc_639cf5
public loc_639d1b
public loc_639d22
public loc_639d40
public loc_639d5e
public loc_639d97
public loc_639d9b
public loc_639da5
public loc_639db3
public loc_639dba
public loc_639dcc
.text segment byte public use32 'CODE'
CTaskComplexSunbathe__m24:
push esi
push edi
mov esi, ecx
call near ptr _rand
mov edi, dword ptr [esp + 0Ch]
cmp dword ptr [edi + 0598h], 5
jne short loc_639cf5
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859024]
call near ptr __ftol2
mov ecx, 2
sub ecx, eax
mov dword ptr [esi + 020h], ecx
jmp short loc_639d22
loc_639cf5:
movsx edx, word ptr [edi + 022h]
push edx
call near ptr sub_611760
add esp, 4
test al, al
je short loc_639d1b
call near ptr _rand
cmp eax, 03FFFh
setl al
movzx eax, al
mov dword ptr [esi + 020h], eax
jmp short loc_639d22
loc_639d1b:
mov dword ptr [esi + 020h], 1
loc_639d22:
mov ecx, dword ptr [esi + 024h]
mov al, byte ptr [ecx + 010h]
test al, al
jne short loc_639d40
mov edx, dword ptr [esi + 02Ch]
add edx, 063E7h
push 8
push edx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_639d40:
mov eax, dword ptr [esi + 028h]
mov cl, byte ptr [eax + 010h]
test cl, cl
jne short loc_639d5e
mov ecx, dword ptr [esi + 030h]
add ecx, 063E7h
push 8
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_639d5e:
mov ecx, esi
mov byte ptr [esi + 0Dh], 0
call near ptr sub_632190
mov cl, byte ptr [esi + 0Ch]
test cl, cl
je short loc_639d97
test al, al
je short loc_639d9b
mov eax, dword ptr [esi + 034h]
test eax, eax
jne short loc_639dba
mov edx, dword ptr [esi + 028h]
mov al, byte ptr [edx + 010h]
test al, al
je short loc_639dba
push edi
push 01ACh
mov ecx, esi
call near ptr sub_638290
pop edi
pop esi
ret 4
loc_639d97:
test al, al
jne short loc_639da5
loc_639d9b:
mov ecx, dword ptr [esi + 024h]
mov dl, byte ptr [ecx + 010h]
test dl, dl
je short loc_639db3
loc_639da5:
mov edx, dword ptr [esi + 024h]
mov cl, byte ptr [edx + 010h]
test cl, cl
jne short loc_639dcc
test al, al
jne short loc_639dba
loc_639db3:
pop edi
xor eax, eax
pop esi
ret 4
loc_639dba:
push edi
push 0CAh
mov ecx, esi
call near ptr sub_638290
pop edi
pop esi
ret 4
loc_639dcc:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 014h], eax
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86e668]
call near ptr __ftol2
mov ecx, 04E20h
sub ecx, eax
mov dword ptr [esi + 018h], ecx
push edi
mov byte ptr [esi + 01Ch], 1
push 01A2h
mov ecx, esi
mov byte ptr [esi + 0Dh], 1
call near ptr sub_638290
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
