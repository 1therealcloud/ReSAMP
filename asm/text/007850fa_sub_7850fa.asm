.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_784b99:near
extern sub_784bb5:near
extern sub_784bd1:near
extern unk_87b0f0:byte
public sub_7850fa
public loc_785113
public loc_785124
public loc_78512a
public loc_785133
public loc_78513f
public loc_785150
public loc_785156
public loc_78515f
public loc_78516b
public loc_78517c
public loc_785182
public loc_78518b
.text segment byte public use32 'CODE'
sub_7850fa:
push ebx
push esi
mov esi, ecx
xor ebx, ebx
cmp dword ptr [esi + 010h], ebx
push edi
mov dword ptr [esi], offset unk_87b0f0
je short loc_785133
xor edi, edi
cmp dword ptr [esi + 4], ebx
jbe short loc_78512a
loc_785113:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edi*4]
cmp ecx, ebx
je short loc_785124
push 1
call near ptr sub_784b99
loc_785124:
inc edi
cmp edi, dword ptr [esi + 4]
jb short loc_785113
loc_78512a:
push dword ptr [esi + 010h]
call near ptr _ZdlPv
pop ecx
loc_785133:
cmp dword ptr [esi + 014h], ebx
je short loc_78515f
xor edi, edi
cmp dword ptr [esi + 8], ebx
jbe short loc_785156
loc_78513f:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + edi*4]
cmp ecx, ebx
je short loc_785150
push 1
call near ptr sub_784bb5
loc_785150:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_78513f
loc_785156:
push dword ptr [esi + 014h]
call near ptr _ZdlPv
pop ecx
loc_78515f:
cmp dword ptr [esi + 018h], ebx
je short loc_78518b
xor edi, edi
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_785182
loc_78516b:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + edi*4]
cmp ecx, ebx
je short loc_78517c
push 1
call near ptr sub_784bd1
loc_78517c:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_78516b
loc_785182:
push dword ptr [esi + 018h]
call near ptr _ZdlPv
pop ecx
loc_78518b:
pop edi
pop esi
pop ebx
ret
.text ends
end
