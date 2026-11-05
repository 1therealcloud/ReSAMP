.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0strstreambuf@@QAE@H@Z:near
extern _Znwj:near
extern __CxxThrowException@8:near
extern __TI3?AVlength_error@std@@:byte
extern _eh_handler_5eccb0:near
extern _vmt_length_error:byte
extern aVectorTTooLong:byte
extern sub_4f3f60:near
extern sub_5ecab0:near
public sub_5eccb0
public loc_5ecce5
public loc_5ecd4c
public loc_5ecd60
.text segment byte public use32 'CODE'
sub_5eccb0:
push -1
push offset _eh_handler_5eccb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 044h
mov eax, offset aVectorTTooLong
mov dword ptr [esp + 018h], 0Fh
mov dword ptr [esp + 014h], 0
mov byte ptr [esp + 4], 0
lea edx, [eax + 1]
loc_5ecce5:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5ecce5
sub eax, edx
push eax
push offset aVectorTTooLong
lea ecx, [esp + 8]
call near ptr sub_4f3f60
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
lea ecx, [esp + 020h]
mov dword ptr [esp + 050h], 0
call near ptr ??0strstreambuf@@QAE@H@Z
push offset __TI3?AVlength_error@std@@
lea ecx, [esp + 020h]
push ecx
mov dword ptr [esp + 024h], offset _vmt_length_error
call near ptr __CxxThrowException@8
db 0CCh ; int3 
nop
nop
nop
nop
nop
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], ecx
jne short loc_5ecd4c
xor al, al
pop esi
ret 4
loc_5ecd4c:
cmp eax, 03FFFFFFFh
jbe short loc_5ecd60
mov ecx, esi
call near ptr sub_5ecab0
mov al, 1
pop esi
ret 4
loc_5ecd60:
push edi
lea edi, [eax*4]
push edi
call near ptr _Znwj
add edi, eax
add esp, 4
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
