.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0strstreambuf@@QAE@H@Z:near
extern __CxxThrowException@8:near
extern __TI3?AVlength_error@std@@:byte
extern _eh_handler_5ecc30:near
extern _vmt_length_error:byte
extern aVectorTTooLong:byte
extern sub_4f3f60:near
public _vector___Xlen
public loc_5ecc65
.text segment byte public use32 'CODE'
_vector___Xlen:
push -1
push offset _eh_handler_5ecc30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 044h
mov eax, offset aVectorTTooLong
mov dword ptr [esp + 018h], 0Fh
mov dword ptr [esp + 014h], 0
mov byte ptr [esp + 4], 0
lea edx, [eax + 1]
loc_5ecc65:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5ecc65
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
.text ends
end
