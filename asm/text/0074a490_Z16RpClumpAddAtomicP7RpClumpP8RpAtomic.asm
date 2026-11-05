.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
.text segment byte public use32 'CODE'
_Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [eax + 8]
lea ecx, [eax + 8]
lea edx, [esi + 040h]
mov dword ptr [esi + 044h], ecx
mov dword ptr [edx], edi
mov edi, dword ptr [ecx]
mov dword ptr [edi + 4], edx
mov dword ptr [ecx], edx
mov dword ptr [esi + 03Ch], eax
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
