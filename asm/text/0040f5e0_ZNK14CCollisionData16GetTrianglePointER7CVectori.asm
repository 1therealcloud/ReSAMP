.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b88:byte
public _ZNK14CCollisionData16GetTrianglePointER7CVectori
.text segment byte public use32 'CODE'
_ZNK14CCollisionData16GetTrianglePointER7CVectori:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 014h]
lea eax, [eax + eax*2]
shl eax, 1
movsx edx, word ptr [edx + eax*1]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [esp + 4]
push esi
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [edx]
mov esi, dword ptr [ecx + 014h]
movsx esi, word ptr [esi + eax*1 + 2]
mov dword ptr [esp + 0Ch], esi
pop esi
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [edx + 4]
mov ecx, dword ptr [ecx + 014h]
movsx eax, word ptr [ecx + eax*1 + 4]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [edx + 8]
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
