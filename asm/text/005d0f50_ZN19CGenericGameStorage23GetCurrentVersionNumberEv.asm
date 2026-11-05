.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen6GetKeyEPKc:near
extern a102855:byte
extern aApr282005:byte
extern aSS:byte
extern sprintf:near
public _ZN19CGenericGameStorage23GetCurrentVersionNumberEv
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage23GetCurrentVersionNumberEv:
sub esp, 028h
push offset a102855
push offset aApr282005
lea eax, [esp + 8]
push offset aSS
push eax
call near ptr sprintf
lea ecx, [esp + 010h]
push ecx
call near ptr _ZN7CKeyGen6GetKeyEPKc
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
