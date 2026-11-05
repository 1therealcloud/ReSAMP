.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0strstreambuf@@QAE@H@Z:near
extern __CxxThrowException@8:near
extern __EH_prolog:near
extern __TI3?AVout_of_range@std@@:byte
extern _eh_handler_8211fd:near
extern aInvalidStringP:byte
extern sub_4f4170:near
extern sub_4f4230:near
extern unk_887d74:byte
public sub_8211fd
public loc_82123d
.text segment byte public use32 'CODE'
sub_8211fd:
mov eax, offset _eh_handler_8211fd
call near ptr __EH_prolog
sub esp, 044h
push offset aInvalidStringP
lea ecx, [ebp - 028h]
call near ptr sub_4f4170
and dword ptr [ebp - 4], 0
lea eax, [ebp - 028h]
push eax
lea ecx, [ebp - 050h]
call near ptr ??0strstreambuf@@QAE@H@Z
push offset __TI3?AVout_of_range@std@@
lea eax, [ebp - 050h]
push eax
mov dword ptr [ebp - 050h], offset unk_887d74
call near ptr __CxxThrowException@8
db 0CCh ; int3 
loc_82123d:
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr sub_4f4230
mov dword ptr [esi], offset unk_887d74
mov eax, esi
pop esi
ret 4
.text ends
end
