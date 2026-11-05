.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont7NewLineE:byte
extern _ZN5CFont9PS2SymbolE:byte
extern _ZN7CSprite16InitSpriteBufferEv:near
extern unk_c716a8:byte
extern unk_c716b0:byte
extern unk_c71a96:byte
extern unk_c71a9b:byte
extern unk_c71a9c:byte
extern unk_c71acc:byte
public _ZN5CFont12InitPerFrameEv
.text segment byte public use32 'CODE'
_ZN5CFont12InitPerFrameEv:
xor al, al
mov byte ptr ds:[unk_c71a9b], al
mov byte ptr ds:[unk_c71a9c], al
mov byte ptr ds:[unk_c71a96], al
mov byte ptr ds:[_ZN5CFont7NewLineE], al
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], al
mov word ptr ds:[unk_c71acc], 0FFFFh
mov dword ptr ds:[unk_c716a8], offset unk_c716b0
jmp near ptr _ZN7CSprite16InitSpriteBufferEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
