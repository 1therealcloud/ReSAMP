.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CObject14nNoTempObjectsE:byte
public CScriptEngine__cleanUpThisObject
public loc_4866d8
public loc_486713
.text segment byte public use32 'CODE'
CScriptEngine__cleanUpThisObject:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_486713
mov cl, byte ptr [eax + 013Ch]
cmp cl, 2
je short loc_4866d8
cmp cl, 6
jne short loc_486713
loc_4866d8:
mov byte ptr [eax + 013Ch], 3
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 01312D00h
mov dword ptr [eax + 0150h], ecx
mov ecx, dword ptr [eax + 0140h]
and ecx, 0FFFFFF7Fh
mov word ptr [eax + 014Ah], 0FFFFh
mov dword ptr [eax + 0140h], ecx
inc word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_486713:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
