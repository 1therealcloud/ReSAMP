.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_858c54:byte
public CCamera__setZoomFactors
public loc_50d296
.text segment byte public use32 'CODE'
CCamera__setZoomFactors:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_50d296
fadd dword ptr ds:[unk_858c54]
loc_50d296:
mov edx, dword ptr [esp + 8]
fst dword ptr [ecx + 0CA4h]
fadd dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 0CACh], edx
mov dl, byte ptr [esp + 014h]
fstp dword ptr [ecx + 0CA8h]
mov dword ptr [ecx + 0CB0h], eax
mov byte ptr [ecx + 0CB4h], dl
pop ecx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
