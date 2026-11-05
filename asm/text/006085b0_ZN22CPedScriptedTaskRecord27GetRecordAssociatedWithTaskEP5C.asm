.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE:byte
extern unk_c0b1f0:byte
extern unk_c0bbf0:byte
public _ZN22CPedScriptedTaskRecord27GetRecordAssociatedWithTaskEP5CTask
public loc_6085c0
public loc_6085d2
.text segment byte public use32 'CODE'
_ZN22CPedScriptedTaskRecord27GetRecordAssociatedWithTaskEP5CTask:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
xor edx, edx
mov ecx, offset unk_c0b1f0
mov edi, edi
loc_6085c0:
cmp dword ptr [ecx], esi
je short loc_6085d2
add ecx, 014h
inc edx
cmp ecx, offset unk_c0bbf0
jl short loc_6085c0
pop esi
ret
loc_6085d2:
lea eax, [edx + edx*4]
lea eax, [eax*4 + _ZN22CPedScriptedTaskRecord16ms_scriptedTasksE]
pop esi
ret
db 090h,090h
.text ends
end
