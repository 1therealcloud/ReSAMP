.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc:near
extern aS:byte
extern sprintf:near
public _ZN12CAnimManager12LoadAnimFileEPKc
.text segment byte public use32 'CODE'
_ZN12CAnimManager12LoadAnimFileEPKc:
mov eax, dword ptr [esp + 4]
sub esp, 0104h
push esi
push eax
lea ecx, [esp + 8]
push offset aS
push ecx
call near ptr sprintf
lea edx, [esp + 010h]
push edx
push 1
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
push 0
mov esi, eax
push 1
push esi
call near ptr _ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 02Ch
pop esi
add esp, 0104h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
