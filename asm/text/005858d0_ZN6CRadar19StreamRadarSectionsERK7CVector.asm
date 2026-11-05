.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN6CRadar19StreamRadarSectionsEii:near
extern __ftol2:near
extern _ceil:near
extern _floor:near
extern unk_858f44:byte
extern unk_858fbc:byte
extern unk_859a94:byte
public _ZN6CRadar19StreamRadarSectionsERK7CVector
public loc_58592f
.text segment byte public use32 'CODE'
_ZN6CRadar19StreamRadarSectionsERK7CVector:
push esi
mov esi, dword ptr [esp + 8]
fld dword ptr [esi]
push edi
fadd dword ptr ds:[unk_859a94]
sub esp, 8
fmul dword ptr ds:[unk_858f44]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi + 4]
fadd dword ptr ds:[unk_859a94]
mov edi, eax
fmul dword ptr ds:[unk_858f44]
fsubr dword ptr ds:[unk_858fbc]
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
mov cl, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
test cl, cl
jne short loc_58592f
push eax
push edi
call near ptr _ZN6CRadar19StreamRadarSectionsEii
add esp, 8
loc_58592f:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
