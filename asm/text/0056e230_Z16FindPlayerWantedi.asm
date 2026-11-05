.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern unk_b7cd9c:byte
public _Z16FindPlayerWantedi
public loc_56e23f
.text segment byte public use32 'CODE'
_Z16FindPlayerWantedi:
mov eax, dword ptr [esp + 4]
test eax, eax
jge short loc_56e23f
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
loc_56e23f:
imul eax, eax, 0190h
mov eax, dword ptr [eax + unk_b7cd9c]
ret
db 090h,090h,090h,090h
.text ends
end
