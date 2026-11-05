.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfo4InitEv:near
public _ZN17CVehicleModelInfo4InitEv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo4InitEv:
push esi
mov esi, ecx
call near ptr _ZN15CClumpModelInfo4InitEv
or eax, 0FFFFFFFFh
mov dword ptr [esi + 03Ch], eax
mov word ptr [esi + 048h], ax
mov dword ptr [esi + 058h], 04479FF5Ch
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
