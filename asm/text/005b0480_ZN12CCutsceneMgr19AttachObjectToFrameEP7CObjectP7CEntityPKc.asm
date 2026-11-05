.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpAnimBlendClumpFindFrameP7RpClumpPKc:near
public _ZN12CCutsceneMgr19AttachObjectToFrameEP7CObjectP7CEntityPKc
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr19AttachObjectToFrameEP7CObjectP7CEntityPKc:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax + 018h]
push ecx
push eax
call near ptr _Z25RpAnimBlendClumpFindFrameP7RpClumpPKc
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [esp + 0Ch]
add esp, 8
mov dword ptr [ecx + 0180h], 0
mov dword ptr [ecx + 017Ch], eax
ret
db 090h,090h,090h
.text ends
end
