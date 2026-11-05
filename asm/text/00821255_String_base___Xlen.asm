.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0exception@@QAE@ABQBD@Z:near
extern ??0strstreambuf@@QAE@H@Z:near
extern __CxxThrowException@8:near
extern __EH_prolog:near
extern __TI3?AVlength_error@std@@:byte
extern _eh_handler_821255:near
extern _vmt_length_error:byte
extern aStringTooLong:byte
extern sub_4f4170:near
extern unk_887da8:byte
public String_base___Xlen
.text segment byte public use32 'CODE'
String_base___Xlen:
mov eax, offset _eh_handler_821255
call near ptr __EH_prolog
sub esp, 044h
push offset aStringTooLong
lea ecx, [ebp - 028h]
call near ptr sub_4f4170
and dword ptr [ebp - 4], 0
lea eax, [ebp - 028h]
push eax
lea ecx, [ebp - 050h]
call near ptr ??0strstreambuf@@QAE@H@Z
push offset __TI3?AVlength_error@std@@
lea eax, [ebp - 050h]
push eax
mov dword ptr [ebp - 050h], offset _vmt_length_error
call near ptr __CxxThrowException@8
db 0CCh ; int3 
push esi
lea eax, [esp + 8]
push eax
mov esi, ecx
call near ptr ??0exception@@QAE@ABQBD@Z
mov dword ptr [esi], offset unk_887da8
mov eax, esi
pop esi
ret 4
.text ends
end
