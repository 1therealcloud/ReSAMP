.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCannotClipFrom:byte
extern aClipCannotBePe:byte
extern aClipMustBePe_0:byte
extern aClipMustBePerf:byte
extern aInternalErr_20:byte
extern sub_7899a1:near
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7b416c
public loc_7b418a
public loc_7b41a3
public loc_7b41ae
public loc_7b41c6
public loc_7b41d0
public loc_7b41df
public loc_7b4213
public loc_7b4222
public loc_7b4278
public loc_7b427d
public loc_7b4285
public loc_7b4293
.text segment byte public use32 'CODE'
sub_7b416c:
push ebp
mov ebp, esp
push ecx
push ecx
and dword ptr [ebp - 4], 0
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
push edi
jbe short loc_7b41ae
mov edx, dword ptr [eax + 8]
loc_7b418a:
mov ebx, dword ptr [edx]
mov edi, dword ptr [esi + 014h]
mov edi, dword ptr [edi + ebx*4]
mov edi, dword ptr [edi + 0Ch]
cmp edi, dword ptr [ebp - 4]
je short loc_7b41a3
test byte ptr [esi + 092h], 020h
jne short loc_7b41c6
loc_7b41a3:
inc dword ptr [ebp - 4]
add edx, 4
cmp dword ptr [ebp - 4], ecx
jb short loc_7b418a
loc_7b41ae:
test byte ptr [esi + 092h], 020h
je short loc_7b41d0
cmp ecx, 3
je short loc_7b41df
push offset aClipMustBePerf
jmp near ptr loc_7b427d
loc_7b41c6:
push offset aCannotClipFrom
jmp near ptr loc_7b427d
loc_7b41d0:
cmp ecx, 4
je short loc_7b41df
push offset aClipMustBePe_0
jmp near ptr loc_7b427d
loc_7b41df:
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ecx]
cmp edx, dword ptr [esi + 058h]
jne short loc_7b4213
mov eax, dword ptr [esi]
lea edx, [ebp - 4]
push edx
lea edx, [ebp - 8]
push edx
push ecx
mov ecx, esi
call dword ptr [eax + 074h]
test eax, eax
jge short loc_7b4222
push offset aInternalErr_20
push 01194h
push 0
jmp short loc_7b4285
loc_7b4213:
cmp edx, dword ptr [esi + 060h]
jne short loc_7b4278
and dword ptr [ebp - 4], 0
mov eax, dword ptr [ecx + 8]
mov dword ptr [ebp - 8], eax
loc_7b4222:
push 041h
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl short loc_7b4293
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [esi]
mov eax, ecx
or eax, 0FFFFFFF8h
and ecx, 018h
shl eax, 014h
or eax, ecx
mov ecx, dword ptr [ebp - 8]
and ecx, 07FFh
shl eax, 8
or eax, ecx
push 0F0000h
push eax
mov ecx, esi
call dword ptr [edx + 054h]
test eax, eax
jl short loc_7b4293
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7b4293
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7b4293
xor eax, eax
jmp short loc_7b4293
loc_7b4278:
push offset aClipCannotBePe
loc_7b427d:
push 01194h
push dword ptr [eax + 034h]
loc_7b4285:
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
loc_7b4293:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
