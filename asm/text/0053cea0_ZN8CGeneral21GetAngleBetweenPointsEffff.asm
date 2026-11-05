.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _radToDeg:byte
public _ZN8CGeneral21GetAngleBetweenPointsEffff
.text segment byte public use32 'CODE'
_ZN8CGeneral21GetAngleBetweenPointsEffff:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
mov eax, dword ptr [esp + 8]
push ecx
push edx
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fmul dword ptr ds:[_radToDeg]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
